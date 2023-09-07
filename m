From: "pedrovelho" <pedrovelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Thu, 07 Sep 2023 07:25:36 +0000
Message-ID: <118628.c1709616008@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-1709616008
X-GitHub-Login: pedrovelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same happening here with a Canon MF643C. I found a workaround, but yours seems better. Mine was to manually add the name.local expected on '/etc/hosts' file. This only works if your printer has a fixed ip (like 10.1.2.3).

  networking.extraHosts =
  ''
    10.1.2.3 CanonMF643C.local
  '';
