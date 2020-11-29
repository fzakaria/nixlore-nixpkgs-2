From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Sun, 29 Nov 2020 22:52:00 +0000
Message-ID: <105319.c735470579@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#issuecomment-735470579
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> find a better way to create services with no defaults. See "Creating a custom service, using none of the defaults" above. The goal is to get rid of those mkForce. I also require help with this. Maybe have the PAM modules add their entries with mkDefault? Solution is in e356a70

Some explanation regarding this. Due to the way the `security.pam.services.<...>.{auth,account,password,session}` are merged together, we currently (with the commit mentioned above) end up with something like this:
```
config.security.pam.services.<...>.account = mkDefault {
  unix = { ... };
  ldap = { ... };
# ... you get the gist of it
};
```
Each PAM pipeline (auth, account, password, session) is a big `mkDefault`. This is great for services that do not want to register any default. They just have to say:
```
config.security.pam.services.serviceWithoutAccountDefault = {
  account = {};
  auth = {
    customEntry = { ... };
  };
};
```
Which means "hey, I don't want any of those defaults for the account pipeline, here is my custom pipeline for auth, and leave the default for the two other pipelines". Which is great! We want that kind of customization (i.e. service can choose which pipeline they want to override). However, where it falls short is for a user who wants to override the order, for example:
```
config.security.pam.services.login.account.krb5.order = 1;
```
This overrides the whole `account` pipeline and evaluation will fail with `The option 'security.pam.services.login.account.krb5.control' is used but not defined.`. The resulting `login.account` actually looks like this:
```
{
  krb5 = {
    order = 1;
  };
} 
```
and that's it. No wonder it fails.

Now, the solution I see:

* reverting the mentioned commit above: hard pass, it requires services to `mkForce` their customization
* don't do anything: hard pass, we don't want the users to have to rewrite the whole pipeline just for changing the order
* make a `security.pam.services.<...>.includeDefaults` (or `exclude`, more on that later) that is a boolean that services can use to get rid of the defaults: meh, it doesn't allow for the level of customization we currently have, i.e. the ability for services to choose which pipeline they want to override
* make a `security.pam.services.<...>.includeDefaults` (or `exclude`, more on that later) that is a list that defaults to `[ "account", "auth", "password", "session" ]` (`[]` if the option is `exclude`) that explicitly specifies which defaults the services want to keep: and I think I'll go with this one.

Shortcoming of this: requires even more logic then there already is in the modules code, for each pipeline they would have to do something like `pipeline = mkIf (any (p: p == "pipeline") config.includeDefaults) { ... };` which is much too heavy. This means that this step is block by the refactoring described above, i.e. make a `mkPamModule` function to easly create those.

About the `include` or `exclude` choice, I don't know which to choose. Services are more likely to drop all pipelines, which would make using `includeDefaults` easy (just set it to `[]` to ignore all defaults), but then exclude would be more explicit in which pipelines the service drops. Any take on this?

EDIT: formatting, typos
