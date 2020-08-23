From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt514.qtbase build broken on darwin
Date: Sun, 23 Aug 2020 11:40:40 +0000
Message-ID: <95199.c678763658@nixpkgs.nixlore.dev>
In-Reply-To: <95199@nixpkgs.nixlore.dev>
References: <95199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95199#issuecomment-678763658
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a go at fixing this, but they actually use SDKs that were added in 10.13.

For example:
```
rhi/qrhimetal.mm:220:47: error: no type or protocol named 'MTLCaptureScope'
    API_AVAILABLE(macos(10.13), ios(11.0)) id<MTLCaptureScope> captureScope = nil;
                                              ^
rhi/qrhimetal.mm:383:26: error: use of undeclared identifier 'MTLCaptureManager'
        d->captureMgr = [MTLCaptureManager sharedCaptureManager];
                         ^
rhi/qrhimetal.mm:389:25: error: property 'label' not found on object of type 'id'
        d->captureScope.label = label.toNSString();
                        ^
rhi/qrhimetal.mm:1197:25: warning: instance method '-pushDebugGroup:' not found (return type defaults to 'id') [-Wobjc-method-access]
            [cbD->d->cb pushDebugGroup: str];
                        ^~~~~~~~~~~~~~
rhi/qrhimetal.mm:1211:25: warning: instance method '-popDebugGroup' not found (return type defaults to 'id') [-Wobjc-method-access]
            [cbD->d->cb popDebugGroup];
                        ^~~~~~~~~~~~~
rhi/qrhimetal.mm:1264:26: warning: instance method '-beginScope' not found (return type defaults to 'id') [-Wobjc-method-access]
        [d->captureScope beginScope];
                         ^~~~~~~~~~
rhi/qrhimetal.mm:1318:26: warning: instance method '-endScope' not found (return type defaults to 'id') [-Wobjc-method-access]
        [d->captureScope endScope];
                         ^~~~~~~~
rhi/qrhimetal.mm:2941:20: error: use of undeclared identifier 'MTLVertexFormatUCharNormalized'
            return MTLVertexFormatUCharNormalized;
                   ^
rhi/qrhimetal.mm:3643:22: error: property 'displaySyncEnabled' not found on object of type 'CAMetalLayer *'
            d->layer.displaySyncEnabled = NO;
                     ^
```
http://codeworkshop.net/objc-diff/sdkdiffs/macos/10.13/Metal.html

For the curious https://github.com/eqyiel/nixpkgs/commit/50c2b5fd030459ff9508f65e9ffdebad0de36a63
