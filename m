From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 14:39:56 +0000
Message-ID: <186643.r1072091013@nixpkgs.nixlore.dev>
In-Reply-To: <186643@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#pullrequestreview-1072091013
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I also think ordering of attributes looks nicest with something as follows:
```
stdenv.mkDerivation {
  pname
  version

  src

  patches

  nativeBuildInputs

  buildInputs

  (attributes effecting the build, things like `enableParallelBuilding` and `cmakeDir`)

  (phases in the order they're ran)
}
```
Note that there aren't any hard guidelines on this, its just something that I think would increase readability of this derivation.
