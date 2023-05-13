From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: disable version check
Date: Sat, 13 May 2023 02:01:47 +0000
Message-ID: <231409.rc1192899941@nixpkgs.nixlore.dev>
In-Reply-To: <231409.patch.9e177809688a@nixpkgs.nixlore.dev>
References: <231409@nixpkgs.nixlore.dev> <231409.patch.9e177809688a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231409#discussion_r1192899941
X-GitHub-Login: NickCao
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

Do we have to use these unicode?
```suggestion
      --set-default VAGRANT_CHECKPOINT_DISABLE 1
```
