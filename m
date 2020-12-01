From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Editable install with poetry
Date: Tue, 01 Dec 2020 17:02:25 +0000
Message-ID: <105593.c736685573@nixpkgs.nixlore.dev>
In-Reply-To: <105593@nixpkgs.nixlore.dev>
References: <105593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105593#issuecomment-736685573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PYTHONPATH=. seems to do the trick. I was worried that my entrypoints wouldn't be found etc but so far it looks ok. 

Yes, those won't get picked up. You really need to do a build then, and then put the `bin/` on PATH.

> Looking at the wrapper I wonder how it picks up my PYTHONPATH though ? (I know it's a silly question)

The Python interpreter always listens to `PYTHONPATH`, unless instructed not to.
