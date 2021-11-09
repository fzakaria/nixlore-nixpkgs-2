From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsbsms: init at 2.0.2 and 2.3.0
Date: Tue, 09 Nov 2021 21:11:15 +0000
Message-ID: <145154.c964547096@nixpkgs.nixlore.dev>
In-Reply-To: <145154@nixpkgs.nixlore.dev>
References: <145154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145154#issuecomment-964547096
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is failing on aarch because flags `-msse` is for x86 only. i tried adding 
```nix
  # Fix buidling in platforms other than x86
  SBSMS_CFLAGS = (
    if stdenv.isx86_64 then "$SBSMS_CFLAGS -msse"
    else "$SBSMS_CFLAGS"
  );
  CXXFLAGS = lib.optionalString stdenv.isx86_64 "-msse";
```

but seems like it's not accomplishing what i want
