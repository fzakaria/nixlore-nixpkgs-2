From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `docker compose` does not report version correctly
Date: Mon, 13 Dec 2021 18:08:41 +0000
Message-ID: <150574.c992736564@nixpkgs.nixlore.dev>
In-Reply-To: <150574@nixpkgs.nixlore.dev>
References: <150574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150574#issuecomment-992736564
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @whentze!

I think your second solution can work if you change it to:

```nix
{
  ldflags = ["-X github.com/docker/compose/v2/internal.Version=${version}"];
}
```

You can find it in the documentation: https://nixos.org/manual/nixpkgs/stable/#ssec-go-common-attributes
