From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.14.0 -> 1.32.1
Date: Tue, 02 Nov 2021 09:54:03 +0000
Message-ID: <143693.rc740888907@nixpkgs.nixlore.dev>
In-Reply-To: <143693.patch.33c991cf656b@nixpkgs.nixlore.dev>
References: <143693@nixpkgs.nixlore.dev> <143693.patch.33c991cf656b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143693#discussion_r740888907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -1,76 +1,81 @@
> [...]
>    postPatch = ''
> -    sed -e 's,https://github.com/nlohmann/json/releases/download/v3.4.0/json.hpp,file://${_nlohmann_json},' \
> -    -i cmake/DownloadNlohmannJson.cmake
> +    substituteInPlace \
> +      external/googleapis/CMakeLists.txt \
> +      --replace \
> +      "https://github.com/googleapis/googleapis/archive/${googleapisRev}.tar.gz" \
> +      "file://${googleapis}"

```suggestion
    substituteInPlace external/googleapis/CMakeLists.txt \
      --replace "https://github.com/googleapis/googleapis/archive/${googleapisRev}.tar.gz" "file://${googleapis}"
```

usually we format it like this.
