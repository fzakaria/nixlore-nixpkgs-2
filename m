From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support setting defaults for security.acme.certs
Date: Sat, 27 Nov 2021 17:51:33 +0000
Message-ID: <138478.c980766284@nixpkgs.nixlore.dev>
In-Reply-To: <138478@nixpkgs.nixlore.dev>
References: <138478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138478#issuecomment-980766284
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turned out to be quite the handful to implement! Firstly, it took quite some discussion to figure out where best to place these two levels of defaults were. We settled on `config.security.acme.defaults` for the following reasons:

- Clarity of intention. If they simply sat at `config.security.acme` one might initially raise an eyebrow as to why all the `.certs` options are duplicated a layer below.
- Ease of overriding. I plan to add a `config.security.acme.certs.${cert}.inheritDefaults` option which will toggle whether these options are pulled for a given cert or not. If you want to bring in just a few of the defaults, you can combine this with `{ inherit (config.security.acme.defaults) valYouWant; }` for specific defaults or a `filterAttrs`-style selection. You could also leave inheritDefaults alone and set the unwanted values to their _true_ defaults.

Additionally, implementing the example you gave in this ticket of specifying dnsProvider defaults for httpd/nginx-generated certs was a bit tricky. `webroot` and `dnsProvider` are mutually exclusive so I had to add a way of setting `vhost.acmeRoot` to `null` which in turn would avoid overriding the `webroot` configured from the acme module. Docs will follow on how to set this up :)
