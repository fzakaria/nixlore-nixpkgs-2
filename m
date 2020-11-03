From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose leaks python in PATH
Date: Tue, 03 Nov 2020 23:03:51 +0000
Message-ID: <102468.c721419872@nixpkgs.nixlore.dev>
In-Reply-To: <102468@nixpkgs.nixlore.dev>
References: <102468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102468#issuecomment-721419872
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you all for the details, I will try bumping see if that changes the behavior (and report back). For my usage, it was enough to swap both in the buildInputs, to:
```  
buildInputs = with nixpkgs; [
    myPythonEnv
   old.docker-compose
    
  ];
```
so that myPythonEnv's appears in PATH first. closing.
