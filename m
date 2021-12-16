From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Thu, 16 Dec 2021 03:31:46 +0000
Message-ID: <147015.c995408056@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-995408056
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing I spent some time on this tonight and found out something rather unfortunate... this apache module isn't a typical mpm like "prefork", "worker", and "event" are. This module actually **depends** on the "prefork" mpm, even though the documentation implies it is a replacement.

In conclusion, I was incorrect and you should drop the second commit. I apologize for having wasted your time on this. I think the upstream documentation isn't great :disappointed:

I'll merge this once we drop the second commit. Thanks for your patience and understanding.
