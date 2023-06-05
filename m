From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman Interceptor not connecting
Date: Mon, 05 Jun 2023 10:29:23 +0000
Message-ID: <114429.c1576537383@nixpkgs.nixlore.dev>
In-Reply-To: <114429@nixpkgs.nixlore.dev>
References: <114429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114429#issuecomment-1576537383
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because `InterceptorBridge` is downloaded manually by the Postman. Therefor, the binary can't be executed due to missing lib.

```
$ ls ~/.postman/InterceptorBridge/InterceptorBridge 
/home/username/postman/InterceptorBridge/InterceptorBridge

$ ldd ~/.postman/InterceptorBridge/InterceptorBridge 
	libstdc++.so.6 => not found
```

The solution is somehow to patch the `InterceptorBridge` ourselves, using `patchelf`. I've not tried.

I don't think it is under the scope of Nixpkgs, because Postman is proprietary app binary-only.
