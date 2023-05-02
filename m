From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: EASYROAM
Date: Tue, 02 May 2023 01:16:42 +0000
Message-ID: <228158.c1530741088@nixpkgs.nixlore.dev>
In-Reply-To: <228158@nixpkgs.nixlore.dev>
References: <228158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228158#issuecomment-1530741088
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is generally not a good idea to include passwords in any .nix file as it would be readable by any process on your system

a better way to enter the password would be using a line like
```
password="@EDUROAM_PASSWORD@"
```
creating /root/wireless.env with the contents
```
EDUROAM_PASSWORD="very cool password"
```

and then setting 
`networking.wireless.environmentFile = "/root/wireless.env"`
The quotes around `/root/wireless.env` are important to keep the file out of the nix store

see https://search.nixos.org/options?channel=22.11&show=networking.wireless.environmentFile&from=0&size=50&sort=relevance&type=packages&query=networking.wireless.environmentFile for more information
