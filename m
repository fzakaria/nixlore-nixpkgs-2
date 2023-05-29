From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.clion - hash mismatch
Date: Mon, 29 May 2023 08:15:49 +0000
Message-ID: <234716.c1566741750@nixpkgs.nixlore.dev>
In-Reply-To: <234716@nixpkgs.nixlore.dev>
References: <234716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234716#issuecomment-1566741750
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried wget on virtual machine with Japanese and HK VPNs, and found out it is mainly problem with HK region:

JP VPN:
```
wget https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
--2023-05-29 16:06:49--  https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
Loaded CA certificate '/etc/ssl/certs/ca-certificates.crt'
Resolving download.jetbrains.com (download.jetbrains.com)... 34.254.135.210, 54.72.103.136, 2a05:d018:13b2:dd02:7d5c:e0af:61:91fc, ...
Connecting to download.jetbrains.com (download.jetbrains.com)|34.254.135.210|:443... connected.
HTTP request sent, awaiting response... 302 Moved Temporarily
Location: https://download-cdn.jetbrains.com/cpp/CLion-2023.1.3.tar.gz [following]
--2023-05-29 16:06:50--  https://download-cdn.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
Resolving download-cdn.jetbrains.com (download-cdn.jetbrains.com)... 13.33.174.72, 13.33.174.24, 13.33.174.76, ...
Connecting to download-cdn.jetbrains.com (download-cdn.jetbrains.com)|13.33.174.72|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 858462753 (819M) [binary/octet-stream]
Saving to: ‘CLion-2023.1.3.tar.gz’

CLion-2023.1.3.tar. 100%[===================>] 818.69M  48.0MB/s    in 19s     

2023-05-29 16:07:09 (43.0 MB/s) - ‘CLion-2023.1.3.tar.gz’ saved [858462753/858462753]

[esavkin@esavkin-standardpcq35ich92009 ~]$ sha256sum CLion-2023.1.3.tar.gz 
7ea6a7d18cac5c7c89a3e1dd4d3870f74762d4c9378c31a3753fd37f50cf2832  CLion-2023.1.3.tar.gz
```

HK VPN:
```
 wget https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
--2023-05-29 16:10:06--  https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
Loaded CA certificate '/etc/ssl/certs/ca-certificates.crt'
Resolving download.jetbrains.com (download.jetbrains.com)... 34.254.135.210, 54.72.103.136, 2a05:d018:13b2:dd03:fcce:b082:600f:a666, ...
Connecting to download.jetbrains.com (download.jetbrains.com)|34.254.135.210|:443... connected.
HTTP request sent, awaiting response... 302 Moved Temporarily
Location: https://download-cdn.jetbrains.com/cpp/CLion-2023.1.3.tar.gz [following]
--2023-05-29 16:10:07--  https://download-cdn.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
Resolving download-cdn.jetbrains.com (download-cdn.jetbrains.com)... 54.192.18.92, 54.192.18.110, 54.192.18.59, ...
Connecting to download-cdn.jetbrains.com (download-cdn.jetbrains.com)|54.192.18.92|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 858462753 (819M) [binary/octet-stream]
Saving to: ‘CLion-2023.1.3.tar.gz’

CLion-2023.1.3.tar. 100%[===================>] 818.69M  38.2MB/s    in 23s     

2023-05-29 16:10:30 (35.6 MB/s) - ‘CLion-2023.1.3.tar.gz’ saved [858462753/858462753]

[esavkin@esavkin-standardpcq35ich92009 ~]$ sha256sum CLion-2023.1.3.tar.gz 
b5f3f0b270a2ed478b272547c2a44a2b9f30be740d5a965c8524a01e9a2cf191  CLion-2023.1.3.tar.gz
```
