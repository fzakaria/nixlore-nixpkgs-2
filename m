From: "hardselius" <hardselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steampipe: init at 0.8.5
Date: Tue, 12 Oct 2021 09:53:10 +0000
Message-ID: <141351.rc726955723@nixpkgs.nixlore.dev>
In-Reply-To: <141351.rc726937335@nixpkgs.nixlore.dev>
References: <141351@nixpkgs.nixlore.dev> <141351.rc726937335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141351#discussion_r726955723
X-GitHub-Login: hardselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe/default.nix b/pkgs/tools/misc/steampipe/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "steampipe";
> +    rev = "v${version}";
> +    sha256 = "sha256-3vetSUJwCeaBzKj+635siskfcDPs/kkgCH954cg/REA=";
> +  };
> +
> +  vendorSha256 = "sha256-TGDFNHWWbEy1cD7b2yPqAN7rRrLvL0ZX/R3BWGRWjjw=";
> +
> +  doCheck = false;

Sure, I'll add a comment. Tests are failing without that line and judging by the output it's hard to know why. Here's an example:

```
=== RUN   TestCounter
    group_counter_test.go:117: Test: '1/10 max 1/10'' FAILED : 
        expected:
        1 / 10 
        got:
        1 / 10 
    group_counter_test.go:117: Test: '1/10 max 10/10'' FAILED : 
        expected:
         1 / 10 
        got:
         1 / 10 
    group_counter_test.go:117: Test: '1/10 max 10/100'' FAILED : 
        expected:
         1 /  10 
        got:
         1 /  10 
    group_counter_test.go:117: Test: '1/10 max 100/1000'' FAILED : 
        expected:
          1 /    10 
        got:
          1 /    10 
    group_counter_test.go:117: Test: '10/500 max 100/1000'' FAILED : 
        expected:
         10 /   500 
        got:
         10 /   500 
    group_counter_test.go:117: Test: '10/1000 max 100/1000'' FAILED : 
        expected:
         10 / 1,000 
        got:
         10 / 1,000 
    group_counter_test.go:117: Test: '0/1000 max 100/1000'' FAILED : 
        expected:
          0 / 1,000 
        got:
          0 / 1,000 
```
