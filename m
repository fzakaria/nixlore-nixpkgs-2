From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: msmtp: msmtpq broken on darwin (ping)
Date: Mon, 21 Nov 2022 16:15:31 +0000
Message-ID: <195532.c1322306182@nixpkgs.nixlore.dev>
In-Reply-To: <195532@nixpkgs.nixlore.dev>
References: <195532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195532#issuecomment-1322306182
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to make the PR, though I didn't quite understand your first sentence. Which option would you prefer?

I've been wrapping `msmtpq` to use `EMAIL_CONN_TEST` of `n` — this has been working fine.

```nix
{ makeWrapper, msmtp, runCommandLocal }:
runCommandLocal "wrap-msmtmp"
{
  buildInputs = [ makeWrapper ];
} ''
  mkdir -p "$out/bin"
  makeWrapper "${msmtp}/bin/msmtpq" "$out/bin/msmtpq" \
    --argv0 msmtpq \
    --set EMAIL_CONN_TEST n
''
```

I could adjust the derivation (probably by patching in `EMAIL_CONN_TEST=${EMAIL_CONN_TEST:-n}`, on darwin only). Does that seem reasonable?
