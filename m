From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Mon, 19 Sep 2022 00:00:18 +0000
Message-ID: <190493.c1250415746@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1250415746
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that is a good point. Well I can confirm that I somehow got into this state and that [the commit I referenced fixed it](https://github.com/NixOS/nixpkgs/commit/904276066ba98811ef755ea29f512f1240ff2db8). I'm trying to figure out exactly how I managed to get there. I see that the email has been part of the account hash for years (https://github.com/NixOS/nixpkgs/commit/85769a8cd8012e5dfb907f49555ccc7c3c5a9d35).

Now I'm wishing I had logs of what was in that accountHash directory. Because even the fix is checking in the existing directory. Maybe there is some way that we can create a subdirectory there before registering? Or maybe registration failed?
