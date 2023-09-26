From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yadm
Date: Tue, 26 Sep 2023 16:10:12 +0000
Message-ID: <257078.c1735855747@nixpkgs.nixlore.dev>
In-Reply-To: <257078@nixpkgs.nixlore.dev>
References: <257078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257078#issuecomment-1735855747
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many days does it typically take for PR merge to availability in `nixos-unstable`?

IME generally about 2 days. I'm not sure what we're held up for. AFAIK longer timelines generally boil down to something getting broken in master that isn't easy to fix, or something high priority that requires a lot of rebuilds also being in the pipeline.

> Ah, I saw oil referenced in the logs but thought it must be a separate project from the shell.

It is and isn't. Oil doesn't intentionally publish itself or its parser as a python library. I maintain a set of patches against it to achieve that.

> As far as I know they're moving away from Python, right? 

It's complicated. They're working on a translation to C++, but it's automated and not a one-time translation or rewrite. The project will still be developed mainly in ~python. (It's technically a vendored fork/subset of python2 with features Oil doesn't need removed for performance. We differ here in just using nixpkgs python2.)

> Maybe the dependency will eventually be replaced.

I expect so. There are at least two paths out:
- Replace direct reliance on oil's python code once it has some kind of official/intentional API for interchanging parse trees. This is on the roadmap, though I haven't had time/energy to check up on it. 

    (FWIW, this is work ~we could be helping with. Early this year I did start trying to help with some refactoring on Oil's end that would lead this way, but other work forced its way onto my plate just as I was getting traction.)

- Write a python binding for the C++ translation.
