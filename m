From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow passing a template config file to gitlab-runner register
Date: Mon, 09 Nov 2020 22:22:23 +0000
Message-ID: <103210.c724313699@nixpkgs.nixlore.dev>
In-Reply-To: <103210@nixpkgs.nixlore.dev>
References: <103210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103210#issuecomment-724313699
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some options cannot be passed to gitlab-runner service, for example, the autoscaling periods, replacing off-peak-time configuration for the machine executor.

Everything that you can do using `gitlab-runner register` can be configured via `registrationConfigFile` or `registrationFlags`.

> What do you think about adding an option to pass a template toml configuration file?
>
> https://docs.gitlab.com/runner/register/#runners-configuration-template-file

Using `registrationConfigFile` option:
```
services.gitlab-runner.services.<name>.registrationConfigFile = pkgs.writeText "gitlab-runner-registration" ''
    TEMPLATE_CONFIG_FILE=${pkgs.writeText "template.toml" ''
      <template here>
    ''}
  '';
};
```
Using `registrationFlags` option:
```
services.gitlab-runner.services.<name>.registrationFlags = [
  "--template-config" (pkgs.writeText "template.toml" ''
    <template here>
  '')
];
```
Consult `gitlab-runner register --help` for more options.
