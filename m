From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Tue, 07 Jan 2025 15:38:48 +0000
Message-ID: <222407.c2575603896@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2575603896
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, the problems seem limited to erlang_27 (and probably ex_doc related).
> 
> ```
> ❯ for cross in aarch64-multiplatform aarch64-multiplatform-musl armv7l-hf-multiplatform riscv64
>       for erlang in 25 26
>           for elixir in 15 16 17
>               echo .#pkgsCross.$cross.beam_minimal.packages.erlang_$erlang.elixir_1_$elixir
>           end
>       end
>   end | xargs nix build --keep-going --print-out-paths --print-build-logs
> /nix/store/p1j4az30y10xbfs9ypy41yslk10s3gbz-elixir-aarch64-unknown-linux-gnu-1.15.7
> /nix/store/8d8qrh8znri9bf5krxfi05cf0irpnsnn-elixir-aarch64-unknown-linux-gnu-1.16.3
> /nix/store/mzzdi7pac7vy1g12p6clbcygm9qpcmhc-elixir-aarch64-unknown-linux-gnu-1.17.2
> /nix/store/qflqi4wf7a4n6vsvbmwfw4ypscyjig7f-elixir-aarch64-unknown-linux-gnu-1.15.7
> /nix/store/gr1mavrb9w35s5nzqanvbgjp0rkbbxq9-elixir-aarch64-unknown-linux-gnu-1.16.3
> /nix/store/3wi8722ahmz87brbmsdpqymkwbh3jsxd-elixir-aarch64-unknown-linux-gnu-1.17.2
> /nix/store/mj34700328xrs68q7imvzgncyh9w3bd2-elixir-aarch64-unknown-linux-musl-1.15.7
> /nix/store/889g2cm5dqf740yj9l2r3gy5w493pz15-elixir-aarch64-unknown-linux-musl-1.16.3
> /nix/store/lplz2pbg1h2lhm59r56dfhq242klcvby-elixir-aarch64-unknown-linux-musl-1.17.2
> /nix/store/qvr4w2v5v3686j9q9c9v65a45aj46706-elixir-aarch64-unknown-linux-musl-1.15.7
> /nix/store/1b7x5c00v1vlw0790m3m3g892v2a7xzg-elixir-aarch64-unknown-linux-musl-1.16.3
> /nix/store/7jd7qib7ibgdkbigl4n24nsardnscky3-elixir-aarch64-unknown-linux-musl-1.17.2
> /nix/store/cvxzpmg0yab4y1qcmd2nbyffr2c0j1yh-elixir-armv7l-unknown-linux-gnueabihf-1.15.7
> /nix/store/ic67l5ys4qzk4b9qvn5iiy9ss75ys0lz-elixir-armv7l-unknown-linux-gnueabihf-1.16.3
> /nix/store/f6ghqb7wain43cdjic6q1mbhrv3nk0wj-elixir-armv7l-unknown-linux-gnueabihf-1.17.2
> /nix/store/kawrcl8f90kzgvpyikichlz8i7wh4056-elixir-armv7l-unknown-linux-gnueabihf-1.15.7
> /nix/store/k0afb819994h8cwqrc6j01q55qifnig2-elixir-armv7l-unknown-linux-gnueabihf-1.16.3
> /nix/store/n33z6ahgq96l3lb81cakskhs9vmi7lr8-elixir-armv7l-unknown-linux-gnueabihf-1.17.2
> /nix/store/majn9rl77b77hsdi7kdmfxj8m4ypykp8-elixir-riscv64-unknown-linux-gnu-1.15.7
> /nix/store/1l9680hh3a57mc4ccq7k1f3v94r89p6w-elixir-riscv64-unknown-linux-gnu-1.16.3
> /nix/store/0lm9xcdbidrxy9vqdhdqsgyqkiqvq4p9-elixir-riscv64-unknown-linux-gnu-1.17.2
> /nix/store/3grh1jwsvmg8ykjalqwpv3l6w95fr8k9-elixir-riscv64-unknown-linux-gnu-1.15.7
> /nix/store/0sqm44a68nb9715g2m58m0y25lmbzkvs-elixir-riscv64-unknown-linux-gnu-1.16.3
> /nix/store/749bbkczqh9d7bjpaxyp4j2gwar1qrfq-elixir-riscv64-unknown-linux-gnu-1.17.2
> ```

One thing you could do @IslandUsurper is just disable ex_doc for the beam_minimal set. See `beam_nodocs`, i.e.

```
  beam_minimal = callPackage ./beam-packages.nix {
    ex_docSupport = false;
  };
```

Would fit with the minimal mindset probably.
