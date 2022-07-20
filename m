From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Wed, 20 Jul 2022 17:22:39 +0000
Message-ID: <181900.c1190550538@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#issuecomment-1190550538
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peterhoeg what's the benefit of using `resholve` instead of wrapping?

Peter may have distinct reasons, but in a narrow case like this I'd cite two:

1. A wrapped script has per-execution overhead. I'm not familiar with `ix`, so I don't know if it's large enough to be meaningful or not. For example:

     ```console
    $ ./ix -d 44VS
    Wed Jul 20 2022 10:03:31 --> 
    user required
    Wed Jul 20 2022 10:03:31 (195ms)

    $ ./ix -d 44VS
    Wed Jul 20 2022 10:03:34 --> 
    user required
    Wed Jul 20 2022 10:03:34 (189ms)

    $ ./ix -d 44VS
    Wed Jul 20 2022 10:03:36 --> 
    user required
    Wed Jul 20 2022 10:03:37 (186ms)

    $ ix -d 44VS
    Wed Jul 20 2022 10:03:39 --> 
    user required
    Wed Jul 20 2022 10:03:39 (261ms)

    $ ix -d 44VS
    Wed Jul 20 2022 10:03:41 --> 
    user required
    Wed Jul 20 2022 10:03:41 (265ms)

    $ ix -d 44VS
    Wed Jul 20 2022 10:03:43 --> 
    user required
    Wed Jul 20 2022 10:03:43 (268ms)
    ```

2. resholve blocks the build when it finds commands it doesn't have an executable for, so it's helping ensure everything is present and remains present even if the source gets updated to add an extra dependency someday. (I don't really expect that would happen with `ix` given its changelog, but it's still providing the assurance and backstop.)

> Also more generally, if we do it for `ix`, shouldn't we do it for lots of other packages? Then the issue becomes, why not go through an RFC rather than fragmenting nixpkgs further, with no explanation of why each approach is chosen?

I'm a little unsure from the questions, so it's probably good to make sure we're on the same page. `resholve` is providing an API for packaging some Bash/Shell projects, and isn't a general replacement for makeWrapper. It is one of many ways to deal with shell script dependencies alongside options like inlining the script with interpolation, using sed or one of the substitute functions, etc.
