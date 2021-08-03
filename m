From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprotobuf-mutator: init at 1.0
Date: Tue, 03 Aug 2021 21:45:04 +0000
Message-ID: <132488.rc682123426@nixpkgs.nixlore.dev>
In-Reply-To: <132488.rc682097948@nixpkgs.nixlore.dev>
References: <132488@nixpkgs.nixlore.dev> <132488.rc682097948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132488#discussion_r682123426
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprotobuf-mutator/default.nix b/pkgs/development/libraries/libprotobuf-mutator/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # Remove examples as they require to pull external repositories.
> +    rm -R examples/
> +    sed -e 's/add_subdirectory(examples EXCLUDE_FROM_ALL)//' -i CMakeLists.txt
> +
> +    # Pulls an external git repository; Unused except in examples.
> +    rm cmake/external/expat.cmake
> +
> +    cp -R ${googletest_src}/ googletest/

Because it seems necessary to update the permissions on the files.
