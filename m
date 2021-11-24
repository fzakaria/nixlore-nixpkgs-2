From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Wed, 24 Nov 2021 17:45:55 +0000
Message-ID: <146905.c978096437@nixpkgs.nixlore.dev>
In-Reply-To: <146905@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#issuecomment-978096437
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this rewrite I'm a lot more confident that this is actually a good idea. What should still happen before this can be merged:

- [x] Documentation
- [x] Rewrite the context manager logic so that it can be entered multiple times as follows:
  ```py
  @polling_condition
  def foo():
      ...

  with foo:
        ...

  ...

  with foo:
        ...
    ```
   Currently this throws a "weird" error, but it's conceptually perfectly valid. Thus, it should Just Work™️
