From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.8.13 -> 0.8.15
Date: Tue, 08 Sep 2020 16:43:03 +0000
Message-ID: <97268.c689002161@nixpkgs.nixlore.dev>
In-Reply-To: <97268@nixpkgs.nixlore.dev>
References: <97268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97268#issuecomment-689002161
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want to replace pydrive by pydrive2 but that is not packaged.

I finished (I hope!) the PR for pydrive2; it's linked earlier in _this_ PR. Of note, I had to make it Python 3 only due to: https://github.com/NixOS/nixpkgs/blob/33402a812d5c0addb206d15e1426df007eea8b73/pkgs/development/python-modules/google_api_core/default.nix#L9 

Duplicity currently builds for both 2 and 3. I assume that moving Duplicity to pydrive2 implies either Python 3 only or some fancy switching based on context. **Thoughts?**

Of note, [a thread](https://lists.nongnu.org/archive/html/duplicity-talk/2020-06/msg00006.html) on Duplicity's mailing list hints that Python 2 support might be dropped at some point:

>Pure Python 3 code will not be that difficult.  Better testing would help a lot.
>
>Yes, 0.8 is stable, once we got a handle on handling unicode in exceptions.  Yet again, more testing is needed.
>
>Other than getting setup.py to handle dual versions during install, I see no problem with supporting 0.8 for a while longer.  We will have to bite the bullet at some point, but we're not there yet.
