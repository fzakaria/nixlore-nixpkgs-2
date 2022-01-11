From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Tue, 11 Jan 2022 21:12:46 +0000
Message-ID: <152733.rc782528875@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc782051045@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc782051045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r782528875
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gtk3 gsettings-desktop-schemas self]}
> +  '' + lib.optionalString (!faacSupport) ''
> +    substituteInPlace tests/testcases/integration.py --replace \
> +      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
> +      "for encoder in ['fdkaacenc', 'avenc_aac']:"
> +  '';
> +
> +  checkPhase = ''

Yeah, the `FilenameToUriTest` appears to fail because [`filename_to_uri()`](https://github.com/kassoulet/soundconverter/blob/f9c1c96225f2027866f1fc7f2dd584b95673d76d/soundconverter/util/fileoperations.py#L129-L157) appears to convert paths incorrectly:

* Ubuntu: `https://example.com/foo` > `http://example.com/foo`
* Nix: `https://example.com/foo` > `file:///build/soundconverter-4.0.3/http:/example.com/foo`

It's clearly broken, but not sure why.
