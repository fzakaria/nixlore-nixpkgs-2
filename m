From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: disable version check
Date: Sat, 13 May 2023 02:24:01 +0000
Message-ID: <231409.rc1192902120@nixpkgs.nixlore.dev>
In-Reply-To: <231409.rc1192899941@nixpkgs.nixlore.dev>
References: <231409@nixpkgs.nixlore.dev> <231409.rc1192899941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231409#discussion_r1192902120
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -79,7 +79,8 @@ in buildRubyGem rec {
>      in ''
>      wrapProgram "$out/bin/vagrant" \
>        --set GEM_PATH "${deps}/lib/ruby/gems/${ruby.version.libDir}" \
> -      --prefix PATH ':' ${pathAdditions}
> +      --prefix PATH ':' ${pathAdditions} \
> +      --set VAGRANT_CHECKPOINT_DISABLE '✓'

Thanks, I didn’t know about `--set-default`.

All non-empty values enable the disabling, so I avoided common representations of booleans (e.g. `true`, `yes`, `1`) so as not to imply that setting their opposite (`false`, `no`, `0`) would disable disabling. It’s confusing enough that this is a negative setting.

Happy to use whatever is conventional though.
