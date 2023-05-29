From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.clion - hash mismatch
Date: Mon, 29 May 2023 07:46:32 +0000
Message-ID: <234716.c1566704507@nixpkgs.nixlore.dev>
In-Reply-To: <234716@nixpkgs.nixlore.dev>
References: <234716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234716#issuecomment-1566704507
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this: 
```
nix-prefetch-url --type sha256 --print-path https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
14gi5jd1x814hmf9cnhdfjz317rb9ajc4ir54y5lgvd2f2rg1wxm
/nix/store/v4z0j6s09j1b08c4zhhw64x4651821da-CLion-2023.1.3.tar.gz
```
While opening the archive with file-roller, I found out that some files are missing from the list.

Interestingly, I found that the size is the same, but the contents is different when I get it via wget:

```
wget https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
--2023-05-29 15:42:40--  https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
Resolving download.jetbrains.com (download.jetbrains.com)... 2a05:d018:13b2:dd02:7d5c:e0af:61:91fc, 2a05:d018:13b2:dd03:fcce:b082:600f:a666, 54.72.103.136, ...
Connecting to download.jetbrains.com (download.jetbrains.com)|2a05:d018:13b2:dd02:7d5c:e0af:61:91fc|:443... connected.
HTTP request sent, awaiting response... 302 Moved Temporarily
Location: https://download-cdn.jetbrains.com/cpp/CLion-2023.1.3.tar.gz [following]
--2023-05-29 15:42:41--  https://download-cdn.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
Resolving download-cdn.jetbrains.com (download-cdn.jetbrains.com)... 2600:9000:2200:ca00:6:6899:5680:93a1, 2600:9000:2200:1000:6:6899:5680:93a1, 2600:9000:2200:d200:6:6899:5680:93a1, ...
Connecting to download-cdn.jetbrains.com (download-cdn.jetbrains.com)|2600:9000:2200:ca00:6:6899:5680:93a1|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 858462753 (819M) [binary/octet-stream]
Saving to: ‘CLion-2023.1.3.tar.gz’

CLion-2023.1.3.tar. 100%[===================>] 818.69M   102MB/s    in 8.2s    

2023-05-29 15:42:49 (99.8 MB/s) - ‘CLion-2023.1.3.tar.gz’ saved [858462753/858462753]


sha256sum /nix/store/v4z0j6s09j1b08c4zhhw64x4651821da-CLion-2023.1.3.tar.gz Downloads/CLion-2023.1.3.tar.gz CLion-2023.1.3.tar.gz 
b5f3f0b270a2ed478b272547c2a44a2b9f30be740d5a965c8524a01e9a2cf191  /nix/store/v4z0j6s09j1b08c4zhhw64x4651821da-CLion-2023.1.3.tar.gz # nix prefetch
7ea6a7d18cac5c7c89a3e1dd4d3870f74762d4c9378c31a3753fd37f50cf2832  Downloads/CLion-2023.1.3.tar.gz # firefox
b5f3f0b270a2ed478b272547c2a44a2b9f30be740d5a965c8524a01e9a2cf191  CLion-2023.1.3.tar.gz # wget
```
