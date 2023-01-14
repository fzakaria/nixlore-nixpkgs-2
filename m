From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.0 -> 1.66.1
Date: Sat, 14 Jan 2023 04:29:30 +0000
Message-ID: <210139.c1382658355@nixpkgs.nixlore.dev>
In-Reply-To: <210139@nixpkgs.nixlore.dev>
References: <210139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210139#issuecomment-1382658355
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @zowoq @alyssais @figsoda @tjni @NickCao (tagging some folks that have done Rust stuff recently.)

Okay, so, backporting this fix to 1.64 is *hell* due to the added dependencies. My current hack job includes doing this:
```nix
  patches = (lib.imap1 (i: { commit, hash, excludes ? [] }: fetchpatch {
    inherit hash excludes;
    name = "CVE-2022-46176-${builtins.toString i}.patch";
    url = "https://github.com/rust-lang/cargo/commit/${commit}.patch";
    stripLen = 1;
    extraPrefix = "src/tools/cargo/";
  }) [
    { commit = "c9bff1ec6d147e0254ecfcafe6325ef1643edb6d"; excludes = [ "*/Cargo.toml" ]; hash = "sha256-rNldAJOYqYpvqoPw7C9TzedpH5qrgtuNac7XIH8DKhE="; }
    { commit = "95c98116e31d99951b128dbe1564264b7a43f52c"; hash = "sha256-bgA6mzTE7/KGSWL3ANkhnwQYzzpmlRSeNw8B4Hl6YaY="; }
    { commit = "c552222a72f6a40b85d829c1298dee19b45ad3f3"; hash = "sha256-TQfCuoiCTgb6m1/iEFDW9PiHjtzUW6S8OLwgVLjAyF8="; }
    { commit = "e8999621bead5aab94412038cb551b1a5475e554"; hash = "sha256-tpmHi9E1h2xlWa8X6mtq3M/34nazV1yfU3gqa3K1FHg="; }
    { commit = "1ad1d3db10b71805ae9ada9f0ee7366d94adce2a"; hash = "sha256-rCPuVFQqURDkxcYNfaEX1qT27BiAppcWwB2yI65q00g="; }
    { commit = "895031c4c1892dc95cd2774a5f8b173142ba5c2c"; hash = "sha256-Qi7wuLXCxrMpCYqxKFnCn1J8/sav5ps9cNiiUeYxII4="; }
    { commit = "cb9eeffdfba8ccff3b018b9b1c72f7dfd7a370f2"; excludes = [ "*/Cargo.toml" ]; hash = "sha256-fSPxH61smQm9OvHbSbefdFBz91xBbm79YDMJCoB8kR4="; }
  ]) ++ [

  ];

  cve-2022-46176-deps = rustPlatform.fetchCargoTarball {
    src = ./CVE-2022-46176-deps;
    name = "CVE-2022-46176-deps";
    CARGO_HTTP_CAINFO = "${buildPackages.cacert}/etc/ssl/certs/ca-bundle.crt";
    SSL_CERT_FILE = "${buildPackages.cacert}/etc/ssl/certs/ca-bundle.crt";
    hash = "sha256-uE2YtPH4pxuUWpnco+byoPaO/bOCgFSr9nP9DLYxLN4=";
  };

  postPatch = ''
    unpackFile ${cve-2022-46176-deps}
    mv CVE-2022-46176-deps-vendor.tar.gz cve-2022-46176-deps
  '';
```
(This doesn't even hook up the dependencies, that's a whole mess in it of itself because I need to filter the tree and remove a bunch of stuff.)

So, we have two options here for 22.11:
1. Backport it using weird hacks like the above. I'd really love to not do this, because it just adds increased complexity for no good reason.
2. Bump 22.11 to 1.66.1. This will cause (to my knowledge) zero breaking changes. (The only breaking change in between 1.64.0 and 1.66.1 are that RLS was removed, but we dropped RLS in September, and I really don't think anyone is using it at this point.)

I appreciate any and all thoughts, thanks.
