From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 12:49:42 +0000
Message-ID: <113661.c859558335@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859558335
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   defaultVersion = with versions; switch [ coq.coq-version ssreflect.version ] [
>       { cases = [ "8.13" preds.true  ]; out = "1.5.0"; }
>       { cases = [ "8.12" preds.true  ]; out = "1.4.0"; }
> ```

For comparison, the full snippet with `if` would be:

```nix
{
  defaultVersion = with versions;
     /**/ if coq.coq-version == "8.13" then "1.5.0"
     else if coq.coq-version == "8.12" then "1.4.0"
     else if coq.coq-version == "8.11" then "1.3.2"
     else if coq.coq-version == "8.10" then "1.2.1"
     else if coq.coq-version == "8.9" then "1.1.0"
     else if coq.coq-version == "8.8" then "20190311"
     else if coq.coq-version == "8.7" && isLe "1.8" ssreflect.version then "1.0.0"
     else if coq.coq-version == "8.6" then "20171102"
     else if coq.coq-version == "8.5" then "20170512"
     else null;
}
```

I think arguing over which of those is better won't really lead to any outcome. I do think that the editability of `coqPackages` would suffer without `switch`.
