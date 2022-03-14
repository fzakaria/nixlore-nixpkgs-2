From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 14 Mar 2022 21:49:47 +0000
Message-ID: <162063.rc826409170@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc826367251@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc826367251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r826409170
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -112,17 +203,122 @@ in
> [...]
> +          and users are replaced by dummy users), so tests are complemented by a
> +          logrotate-checkconf service that is enabled by default.
> +          This extra check can be disabled by disabling it at the systemd level with the
> +          <option>services.systemd.services.logrotate-checkconf.enable</option> option.
> +
> +          Conversely there are still things that might make this check fail incorrectly
> +          (e.g. a file path where we don't have access to intermediate directories, which
> +          are quire unlikely (/var does not exist), but possible):

/var doesn't exist here is not meant as an example of failure (we force missingok for the build-time test config), but as a way of saying permission issues are unlikely: since /var doesn't exist, anything below /var won't fail with a permission error.
That being said I agree it's confusing, I'll just remove this bit.
