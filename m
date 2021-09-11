From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nlohmann_json: 3.9.1 -> 3.10.2 and make checkPhase work
Date: Sat, 11 Sep 2021 13:39:05 +0000
Message-ID: <137019.rc706614418@nixpkgs.nixlore.dev>
In-Reply-To: <137019.patch.1172c99c506e@nixpkgs.nixlore.dev>
References: <137019@nixpkgs.nixlore.dev> <137019.patch.1172c99c506e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137019#discussion_r706614418
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
> @@ -1,41 +1,47 @@
> [...]
>  
> -  # A test cause the build to timeout https://github.com/nlohmann/json/issues/1816
> -  #doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
> -  doCheck = false;
> +  # The tset `cmake_fetch_content_configure` will fail if the test data is downloaded rather than fetching with git
> +  # Use ctest -LE git_required to disable test `git_required` which contains `cmake_fetch_content_configure`
> +  # See https://github.com/nlohmann/json/issues/2845
> +  checkPhase = ''

You should be able to reuse the normal checkPhase: <https://github.com/NixOS/nixpkgs/pull/134801/commits/c611fa4a51fcfde630b5adc594795ff4773986a3#diff-b08d5600eaf919f3e576d221f53ea4dcd2af1ee7af7f25605905e29dc26230e1R33>
