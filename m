From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Thu, 20 Jan 2022 10:35:05 +0000
Message-ID: <152957.c1017337136@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#issuecomment-1017337136
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked this on darwin: it builds, but the tests crash:

```
 python3.8-OpenSfM> collecting ... objc[4817]: Class CaptureDelegate is implemented in both /nix/store/w9gqadll6frp6sw913hlq5r0cylhzrqm-opencv-4.5.2/lib/libopencv_videoio.4.5.dylib (0x108d92630) and /nix/store/iffy67h7fw84ba9n25nw68is7wzhc4nr-opencv-4.5.2/lib/libopencv_videoio.4.5.dylib (0x129ef9630). One of the two will be used. Which one is undefined.
...
python3.8-OpenSfM> [libprotobuf ERROR google/protobuf/descriptor_database.cc:641] File already exists in database: opencv-caffe.proto
python3.8-OpenSfM> [libprotobuf FATAL google/protobuf/descriptor.cc:1371] CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):
python3.8-OpenSfM> libc++abi.dylib: terminating with uncaught exception of type google::protobuf::FatalException: CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):
python3.8-OpenSfM> Fatal Python error: Aborted
```

Does anyone have an idea what's this about?

Full logs: https://github.com/SomeoneSerge/pkgs/runs/4880547540?check_suite_focus=true#step:6:2419
