From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang and elixir broken on macOS Sonoma
Date: Tue, 03 Oct 2023 06:32:43 +0000
Message-ID: <257880.c1744294048@nixpkgs.nixlore.dev>
In-Reply-To: <257880@nixpkgs.nixlore.dev>
References: <257880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257880#issuecomment-1744294048
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, you can also use an overlay for this. It will override erlang at very low level, so you don't have to override erlang related packages separately.

```nix
_final: prev: {
  beam = prev.beam // {
    interpreters = prev.beam.interpreters // {
      erlang_26 = prev.beam.interpreters.erlang_26.overrideAttrs (_finalAttrs: prevAttrs: {
        configureFlags = prevAttrs.configureFlags ++ [ "--disable-jit" ];
      });

      erlang_25 = prev.beam.interpreters.erlang_25.overrideAttrs (_finalAttrs: prevAttrs: {
        configureFlags = prevAttrs.configureFlags ++ [ "--disable-jit" ];
      });
    };
  };
}
```

> I don't know how to override a nested attrset so far. Sorry for the ugly code.
