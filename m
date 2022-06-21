From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Tue, 21 Jun 2022 11:48:42 +0000
Message-ID: <178397.c1161640440@nixpkgs.nixlore.dev>
In-Reply-To: <178397@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#issuecomment-1161640440
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good! Now let's expose the expression e.g. as an atttribute, e.g. `cudaPackages.tensorrt`
You'd need to write an extension for `cudaPackages` namespace.
It's going to be a function of the form `final: prev: { tensorrt = final.callPackage ... { }; }` where `final` an instance of `cudaPackages`.
You'll append it to this list: https://github.com/NixOS/nixpkgs/blob/473669d4603b281946ea0c8d6007e0a6c1900a49/pkgs/top-level/cuda-packages.nix#L61
For now, I think you could define it right there, next to [`cutensorExtension`](https://github.com/NixOS/nixpkgs/blob/473669d4603b281946ea0c8d6007e0a6c1900a49/pkgs/top-level/cuda-packages.nix#L22) (which you can use as a template, by the way)

Also, as Sandro suggests, it won't hurt to start bringing things into a shape right away: let's add a `meta` attribute that would declare the `unfree` license, limit the `platforms` to (I suppose) `x86_64-linux`, and provide a link to some changelog s.t. it's easier to track updates at least manually; let's move the `version` into a `let ... in` that we can reuse it when forming the filenames

I'd also suggest that you run `nixpkgs-fmt` prior to commits if you're not doing that yet
