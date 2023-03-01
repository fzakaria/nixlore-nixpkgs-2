From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule`: `makeWrapperArgs` produces unexpected Bash array elements
Date: Wed, 01 Mar 2023 09:50:46 +0000
Message-ID: <218449.c1449730088@nixpkgs.nixlore.dev>
In-Reply-To: <218449@nixpkgs.nixlore.dev>
References: <218449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218449#issuecomment-1449730088
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using flags with spaces as a derivation attribute can [cause issues](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/no-flags-array.md). I'd append to `makeWrapperArgs` in `preFixup`, as explained in the link:

```
preFixup = ''
  makeWrapperArgs+=(
    --run 'export RUNNER_ROOT="''${RUNNER_ROOT:-"$HOME/.github-runner"}"'
    # etc.
  )
'';
```
