From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Thu, 16 Mar 2023 21:58:33 +0000
Message-ID: <221075.c1472804569@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1472804569
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just tested the module and it works with cage (albeit it was wonky with the fingerprint reader -- it made me click "Login" twice?), but it is pretty awkward to have to do something else in another module just to get this module to do anything

Perhaps we can have it `lib.mkDefault` a `services.greetd.default_session.command` that just uses cage?

That way a user can set their own but it at least does something reasonable by default (assuming `services.greetd.enable` is turned on -- though maybe we can default-enable that too)
