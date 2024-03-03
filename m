From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: init at 4.5.4097
Date: Sun, 03 Mar 2024 13:19:03 +0000
Message-ID: <250627.c1975159385@nixpkgs.nixlore.dev>
In-Reply-To: <250627@nixpkgs.nixlore.dev>
References: <250627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250627#issuecomment-1975159385
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `bin/ride` instead of using `open` on the app seems to crash but display an additional error in the logs:

```
[7229:0303/151658.677513:ERROR:gpu_process_host.cc(985)] GPU process launch failed: error_code=1003
[7229:0303/151658.683098:ERROR:network_service_instance_impl.cc(663)] Network service crashed, restarting service.
[7229:0303/151658.687809:ERROR:gpu_process_host.cc(985)] GPU process launch failed: error_code=1003
[7229:0303/151658.694056:ERROR:network_service_instance_impl.cc(663)] Network service crashed, restarting service.
[7229:0303/151658.695176:ERROR:gpu_process_host.cc(985)] GPU process launch failed: error_code=1003
[7229:0303/151658.700833:ERROR:network_service_instance_impl.cc(663)] Network service crashed, restarting service.
[7229:0303/151658.701697:ERROR:gpu_process_host.cc(985)] GPU process launch failed: error_code=1003
[7229:0303/151658.708398:ERROR:network_service_instance_impl.cc(663)] Network service crashed, restarting service.
[7229:0303/151658.709181:ERROR:gpu_process_host.cc(985)] GPU process launch failed: error_code=1003
```

Wonder if this might have something to do with it:

> Error 1003 can also indicate that your helper apps are not signed and thus are prevented to be launched by gatekeeper. This is required when you use the helper apps without a bundle. If you need some signed (and notarized) helper processes, you can pull them (in certain versions) from my jcefbuild repository on GitHub here: https://github.com/jcefmaven/jcefbuild (I only upload versions that also have a java-cef version, but they all include the normal c++ version from spotify)

Ref: https://magpcss.org/ceforum/viewtopic.php?t=18984
