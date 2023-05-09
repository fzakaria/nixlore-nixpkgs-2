From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to create an output "var"
Date: Tue, 09 May 2023 10:59:58 +0000
Message-ID: <218011.c1539960525@nixpkgs.nixlore.dev>
In-Reply-To: <218011@nixpkgs.nixlore.dev>
References: <218011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218011#issuecomment-1539960525
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed for a while now and still seems to work
```
nix-repl> :b runCommand "test" { outputs = ["out" "var"]; } ''touch $out $var''

This derivation produced the following outputs:
  out -> /nix/store/rpmdx9bqpkzcq42vwx3ib0q19fxyhj26-test
  var -> /nix/store/m4vhv0z0df5cpfihpxqkin0v7rbrywg6-test-var

```
