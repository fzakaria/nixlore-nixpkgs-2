From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 4.208.0 -> 5.264.1
Date: Wed, 05 Apr 2023 17:50:05 +0000
Message-ID: <224795.c1497886711@nixpkgs.nixlore.dev>
In-Reply-To: <224795@nixpkgs.nixlore.dev>
References: <224795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224795#issuecomment-1497886711
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PedroHLC I can't get it to detect glad2 and jinja2 properly, can you help out?

Their `meson.build` is overwriting our PYTHONPATH:
```nix
{
  postPatch = ''
    substituteInPlace meson.build \
      --replace 'python_env.append' '#'
  '';
}
```

PS: `vulkan-headers` is a `nativeBuildInputs` (`python3Packages.*` too), and in `src` the preferred way is `hash = "sha256-..."` instead of `sha256 = "sha256-..."`.
