From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.json-stream: 1.5.1 -> 2.1.1
Date: Wed, 11 Jan 2023 02:19:55 +0000
Message-ID: <210141.rc1066514410@nixpkgs.nixlore.dev>
In-Reply-To: <210141.patch.06166c8c7036@nixpkgs.nixlore.dev>
References: <210141@nixpkgs.nixlore.dev> <210141.patch.06166c8c7036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210141#discussion_r1066514410
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A faster tokenizer for the json-stream Python library";
> +    homepage = "https://github.com/smheidrich/py-json-stream-rs-tokenizer";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ winter ];
> +  };
> +}

Infinite recursion escape with this one weird trick.

```suggestion
let self = buildPythonPackage rec {
  pname = "json-stream-rs-tokenizer";
  version = "0.4.13";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "smheidrich";
    repo = "py-json-stream-rs-tokenizer";
    rev = "v${version}";
    hash = "sha256-9pJi80V7WKvsgtp0ffItWnjoOvFvfE/Sz6y2VlsU+wQ=";
  };

  postPatch = ''
    cp ${./Cargo.lock} ./Cargo.lock
  '';

  cargoDeps = rustPlatform.fetchCargoTarball {
    inherit src postPatch;
    name = "${pname}-${version}";
    hash = "sha256-TjRdHSXHmF6fzCshX1I4Sq+A/fEmBHDPGZvJUxL13aM=";
  };

  nativeBuildInputs = [ setuptools-rust ] ++ (with rustPlatform; [ cargoSetupHook rust.cargo rust.rustc ]);

  doCheck = false; # infinite recursion with json-stream, testing in passthru.tests instead
  
  passthru.tests = {
    doCheck = self.overridePythonAttrs (_: { doCheck = true; });
   };

  meta = with lib; {
    description = "A faster tokenizer for the json-stream Python library";
    homepage = "https://github.com/smheidrich/py-json-stream-rs-tokenizer";
    license = licenses.mit;
    maintainers = with maintainers; [ winter ];
  };
};
in self
```
