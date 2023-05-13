From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: disable version check
Date: Sat, 13 May 2023 02:27:17 +0000
Message-ID: <231409.rc1192902506@nixpkgs.nixlore.dev>
In-Reply-To: <231409.rc1192899941@nixpkgs.nixlore.dev>
References: <231409@nixpkgs.nixlore.dev> <231409.rc1192899941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231409#discussion_r1192902506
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

Maybe there's no such convention here, just unicode sometimes breaks things in subtle ways, such as in https://github.com/NixOS/nixpkgs/pull/225965. And upstream is using `1` in their own tests: https://github.com/hashicorp/vagrant/blob/62c40e7395b57f32c84b95756e81b3164c17a131/test/unit/vagrant/util/checkpoint_client_test.rb#L37
