From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easypdkprog: init at 1.2
Date: Sun, 28 Jun 2020 16:25:38 +0000
Message-ID: <91671.c650789162@nixpkgs.nixlore.dev>
In-Reply-To: <91671@nixpkgs.nixlore.dev>
References: <91671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91671#issuecomment-650789162
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to work now after being merged, but I don't understand why it didn't work before. Do you have any idea why that's the case?

`preInstall` and `postInstall` are run as hooks in `installPhase`. The default `installPhase` looks like this:

```
installPhase() {
    runHook preInstall

    # Do the installPhase stuff

    runHook postInstall
}
```

So if you override `installPhase` they are not run anymore.
