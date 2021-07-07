From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: init at 0.1.0
Date: Wed, 07 Jul 2021 12:17:48 +0000
Message-ID: <129531.r700932209@nixpkgs.nixlore.dev>
In-Reply-To: <129531@nixpkgs.nixlore.dev>
References: <129531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129531#pullrequestreview-700932209
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me (and thanks for adding me to the maintainers :smile:  )

I did a basic test just to see if I could reach the API and it looks good:
```
$ curl -v 'http://127.0.0.1:46731/api/v1/signingCert' -H 'accept: em-certificate-chain' -H 'Content-Type: application/json' -d '{"publicKey": {"content": "string","algorithm": "ecdsa"},"signedEmailAddress": "foo@example.com"}'
*   Trying 127.0.0.1:46731...
* Connected to 127.0.0.1 (127.0.0.1) port 46731 (#0)
> POST /api/v1/signingCert HTTP/1.1
> Host: 127.0.0.1:46731
> User-Agent: curl/7.77.0
> accept: em-certificate-chain
> Content-Type: application/json
> Content-Length: 97
> 
* Mark bundle as not supporting multiuse
< HTTP/1.1 401 Unauthorized
< Content-Type: application/json
< Vary: Origin
< WWW-Authenticate: Bearer realm="https://oauth2.sigstore.dev/auth",scope="openid email", Bearer realm="https://accounts.google.com",scope="openid email"
< Date: Wed, 07 Jul 2021 11:56:38 GMT
< Content-Length: 74
< 
* Connection #0 to host 127.0.0.1 left intact
{"code":401,"message":"authentication credentials could not be validated"}
```
A test with sigstore/sigstore also looks good, I did not go through the whole setup of setting a CA so it fails when it needs to do the signature as expected.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
