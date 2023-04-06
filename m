From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Thu, 06 Apr 2023 16:19:22 +0000
Message-ID: <224828.c1499317731@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1499317731
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yswtrue Just notice that my laptop grows significantly slower and hotter now. In `htop` there is a task named `/proc/self/exe` that eats up 83.9% of MEM. My 32GB RAM is now almost full, plus 20GB swap space. Do you have any idea what is going on?

`/proc/self/exe --type=renderer --no-sandbox --enable-experimental-web-platform-features --js-flags=--harmony-weak-refs --no-zygote --field-trial-handle=10219923597519044465,10419579043188387893,131072 --enable-features=BlockInsecurePrivateNetworkRequests,CookieDeprecationMessages,CriticalClientHint,CrossOriginIsolated,CrossOriginOpenerPolicyAccessReporting,CrossOriginOpenerPolicyReporting,DocumentPolicyNegotiation,EnableNewCanvas2DAPI,FeaturePolicyForClientHints,LangClientHintHeader,OriginIsolationHeader,OriginPolicy,SchemefulSameSite,UserAgentClientHint --disable-features=CrossSiteDocumentBlockingAlways,CrossSiteDocumentBlockingIfIsolating --lang=zh-CN --enable-crash-reporter=, --user-data-dir=/home/shamrock/.config/wechat_devtools --nwapp-path=/opt/apps/github.cytle.wechat-web-devtools/files/nwjs/package.nw --nwjs --extension-process --allow-insecure-localhost --num-raster-threads=4 --enable-main-frame-before-activation --renderer-client-id=5 --shared-files=v8_context_snapshot_data:100`

From the flags, it seems to be something Chromium-based, with language zh-CN, started at around 5 hours ago.

IMHO, a test case should not leave such process staying so long after the container is closed and eating up so much resources. You should warn other contributors in advance if it requires a virtual machine to safely test the program you provide.

![Screenshot_20230407_002821](https://user-images.githubusercontent.com/44064051/230440868-93c5f81b-94cb-470e-9716-671498cb4f8c.png)
