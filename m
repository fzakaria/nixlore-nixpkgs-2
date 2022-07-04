From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Mon, 04 Jul 2022 15:46:50 +0000
Message-ID: <179471.rc913115690@nixpkgs.nixlore.dev>
In-Reply-To: <179471.rc912196804@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.rc912196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r913115690
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -58,9 +59,121 @@ rec {
> [...]
> +              (builtins.attrNames secrets))}
> +        ${pkgs.jq}/bin/jq \
> +          <${setFile} \
> +          >${lib.escapeShellArg output} \
> +          '${lib.concatStringsSep " | "
> +               (lib.imap1
> +                  (index: name: "${name} = $ENV.secret${toString index}")
> +                  (builtins.attrNames secrets))}'

This is an example of how a generated script looks:
```bash
set -o errexit -o pipefail -o nounset -o errtrace
shopt -s inherit_errexit

umask u=rwx,g=,o=
secret1=$(<'/run/keys/aws_access_key')
export secret1

secret2=$(<'/run/keys/aws_access_key')
export secret2

secret3=$(<'/run/keys/oidc_secret')
export secret3

/nix/store/q4rjxagxikpsbvir0clyxk24rn2wckgg-jq-1.6-bin/bin/jq \
  </nix/store/s5nldkzagsydw7pnxqzhc8qwn4iw7dka--var-gitlab-state-config-gitlab.yml-tmp \
  >'/var/gitlab/state/config/gitlab.yml-tmp' \
  '.production.backup.upload.connection.aws_secret_access_key = $ENV.secret1 | .production.object_store.connection.aws_secret_access_key = $ENV.secret2 | .production.omniauth.providers[0].args.client_options.secret = $ENV.secret3'
```
To me, there aren't any obvious places where escaping issues would sneak in, except maybe where the file contents are read into the indexed variables. An alternative could be to use `--slurpfile`, but I have a vague memory of trying that and it not working as expected.
