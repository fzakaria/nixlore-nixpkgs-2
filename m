From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps: build with gcc10
Date: Sat, 28 May 2022 10:46:30 +0000
Message-ID: <175009.c1140235064@nixpkgs.nixlore.dev>
In-Reply-To: <175009@nixpkgs.nixlore.dev>
References: <175009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175009#issuecomment-1140235064
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely a bug and should be reported upstream; AMSDebugVarargs takes in a `ArgStruct args[MPS_ARGS_MAX]`, adds 1 to the args offset and passes it in to another `ArgStruct args[MPS_ARGS_MAX]`, so the last 8 bytes are now outside the original args 
```
poolams.c: In function 'AMSDebugVarargs':
poolams.c:766:3: error: 'AMSVarargs' accessing 512 bytes in a region of size 496 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Werror=stringop-overflow=8;;]
  766 |   AMSVarargs(args + 1, varargs);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
poolams.c:766:3: note: referencing argument 1 of type 'ArgStruct *' {aka 'mps_arg_s *'}
poolams.c:750:13: note: in a call to function 'AMSVarargs'
  750 | static void AMSVarargs(ArgStruct args[MPS_ARGS_MAX], va_list varargs)
      |             ^~~~~~~~~~
cc1: all warnings being treated as errors
```
