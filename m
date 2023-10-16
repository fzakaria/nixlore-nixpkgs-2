From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Mon, 16 Oct 2023 13:19:33 +0000
Message-ID: <257792.c1764471382@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1764471382
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo Just a heads-up: A bunch of `rpy2` tests are failing because the "postFixup" and "postPatch" environment variables contain newline characters and `rpy2` does not sanitize them before processing envvars (see https://github.com/rpy2/rpy2/issues/1066). The exact value of the variables, as appearing in [the CSV exported by R](https://github.com/rpy2/rpy2/blob/f8770064227b2ea5695d8627a4d1476f6d39361a/rpy2/rinterface.py#L1131), is

```
"postFixup","wrapPythonPrograms
"
"postPatch","substituteInPlace 'rpy2/rinterface_lib/embedded.py' --replace '@NIX_R_LIBS_SITE@' \"$R_LIBS_SITE\"
substituteInPlace 'requirements.txt' --replace 'pytest' \"\"
"
```
The "postPatch" variable in particular causes problems in the tests; the handling of "postFixup" does not go too astray and doesn't mess up tests.
