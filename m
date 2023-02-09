From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Thu, 09 Feb 2023 12:12:04 +0000
Message-ID: <215330.rc1101374643@nixpkgs.nixlore.dev>
In-Reply-To: <215330.rc1100882923@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.rc1100882923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1101374643
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -34,12 +36,17 @@ rustPlatform.buildRustPackage rec {
>        openssl
>      ];
>  
> -  # flag added because without end-to-end testing is ran which requires
> -  # additional tooling and servers to test
> +  # TODO: is there a way to spawn an IMAP server to run integration
> +  # tests?

These might be a clear response for you.

```text
When -> the check phase of the flow to build the nix package, but handled by `buildRustPackage` for Rust app.
How  ->  1. need to customize `buildRustPackage` and 
         2. docker image(not reasonable) or `.jar` should be included in this commit of nixpkgs.  
  or
  
How  ->  1. control the integration test flow in Rust test case,
         2. include `.jar` in Rust project or the commit here
         3. add `nativeCheckInputs = [openjdk17-bootstrap];`
```

Currently, this PR is good, and this thread is just a comment/suggestion, not a required review.  :smile: And I am not sure it is also good for @toastal.

I have no permission to merge this, the thing I only have is to reject and close this PR.
Disabled some tests not work with Nix flow in the current PR looks good to me,
so I just provided the information about how to make a compatible test flow to make the integration test works with NixOS. 

Nix is a robust system, Rust is a robust language, and we all love these.:heart:
Somehow we need a new thinking for these, using a docker image to test an app is not suitable, there is nowhere to put `docker run ...` and make everything works.  I hope you can understand, I just want to use my experience and try to save you time without pain.  Thanks for your time to read a lot of words :pray:
