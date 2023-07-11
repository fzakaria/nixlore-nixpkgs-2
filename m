From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: 0.7.1.4 -> 0.7.3.1
Date: Tue, 11 Jul 2023 02:12:03 +0000
Message-ID: <242739.c1629994893@nixpkgs.nixlore.dev>
In-Reply-To: <242739@nixpkgs.nixlore.dev>
References: <242739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242739#issuecomment-1629994893
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that said, this is a (silent-ish) breakage for people currently using the module; as kavita 7.3.1 will start but auth won't work unless they re-generate their secrets.

We can't catch this during evaluation as the secret is only read at runtime, perhaps we could add a preStart check to the systemd module to verify the key is long enough?
