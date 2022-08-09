From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: Try using bats for running lib/tests/modules.sh
Date: Tue, 09 Aug 2022 18:25:15 +0000
Message-ID: <185022.c1209724503@nixpkgs.nixlore.dev>
In-Reply-To: <185022@nixpkgs.nixlore.dev>
References: <185022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185022#issuecomment-1209724503
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a little custom code in resholve's bats helpers to write test cases like [these](https://github.com/abathur/resholve/blob/81c3658c6ad9077c9d82e0abe8be4c636aff3f0c/tests/behavior.bats#L84-L110):
```bash
@test "allow (but do not parse) --fake 'source:path'" {
  require <({
    status 5
    line 3 ends "Unexpected absolute source path."
  })
} <<CASES
resholve --interpreter $INTERP --fake 'source:/not/a/real/script' < absolute_source.sh
CASES

@test "allow (*and* do not parse) --keep 'source:path' + --fake 'source:path'" {
  require <({
    status 0
    line 2 equals "source /not/a/real/script"
  })
} <<CASES
resholve --interpreter $INTERP --keep 'source:/not/a/real/script' --fake 'source:/not/a/real/script' < absolute_source.sh
resholve --interpreter $INTERP --keep '.:/not/a/real/script' --fake 'source:/not/a/real/script' < absolute_source.sh
CASES

@test "objects to unexempted tilde executable paths" {
  require <({
    status 7
    line -1 equals "[ stdinNone ]:2: Can't resolve dynamic command"
  })
} <<CASES
resholve --interpreter $INTERP < $PWD/tests/tilde_dynamic_pipeline.sh
CASES
```
I don't see any material improvements over what you're already getting from the assert library so far (and I haven't tried to support regex), but I could look at splitting it out if it's meaningful.
