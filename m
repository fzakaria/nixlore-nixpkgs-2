From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package-request: deep-translator
Date: Mon, 06 Dec 2021 01:01:37 +0000
Message-ID: <148572.c986347215@nixpkgs.nixlore.dev>
In-Reply-To: <148572@nixpkgs.nixlore.dev>
References: <148572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148572#issuecomment-986347215
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue packaging this library is regarding tests and verification. When I try to package it, I need to disable both `doCheck` and `pythonImportsCheck`, because the initialization of a `deep_translator` instance requires contacting an API and fails with a "Name or service not known" (which I believe it is intended as the build environment is isolated):
```
raise ConnectionError(e, request=request)
requests.exceptions.ConnectionError: HTTPSConnectionPool(host='api.cognitive.microsofttranslator.com', port=443): Max retries exceeded with url: /languages?api-version=3.0&scope=translation (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7ffff5d735b0>: Failed to establish a new connection: [Errno -2] Name or service not known'))
```
If I build it with no imports or test checks, I can use the binary successfully:
```
·> ./result/bin/deep-translator translate -src "en" -tgt "de" -txt "keep it up, you are awesome"
 | Translation from en to de |
Translated text:
 mach weiter so du bist toll
```
