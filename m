From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: unbreak
Date: Sat, 02 Apr 2022 10:07:06 +0000
Message-ID: <166907.c1086607300@nixpkgs.nixlore.dev>
In-Reply-To: <166907@nixpkgs.nixlore.dev>
References: <166907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166907#issuecomment-1086607300
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm davinci-resolve breaks my nixpkgs-review run with:

```
error: undefined variable 'python'

       at /home/runner/.cache/nixpkgs-review/rev-cd8af3ad0ad8cfb2941928b07fc671435288ddc3/nixpkgs/pkgs/applications/video/davinci-resolve/default.nix:157:5:

          156|     xdg-utils # xdg-open needed to open URLs
          157|     python
             |     ^
          158|     # currently they want python 3.6 which is EOL

       … while evaluating the attribute 'passAsFile'

...
```
(Is python [an alias of](https://github.com/NixOS/nixpkgs/blob/fd211d7aaa4210cc9dc9e8e75976dcb5daba5542/pkgs/top-level/aliases.nix#L980) python2 here? :thinking:)
