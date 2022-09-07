From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix does not understand powershellgallery.com API
Date: Wed, 07 Sep 2022 23:19:35 +0000
Message-ID: <190202.c1240012158@nixpkgs.nixlore.dev>
In-Reply-To: <190202@nixpkgs.nixlore.dev>
References: <190202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190202#issuecomment-1240012158
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...btw, a quick bit of implementation advice -- the following works to extract the relevant info from the XML response from the referenced API:
```bash
xmlstarlet sel \
  -N a=http://www.w3.org/2005/Atom \
  -N m=http://schemas.microsoft.com/ado/2007/08/dataservices/metadata \
  -N d=http://schemas.microsoft.com/ado/2007/08/dataservices \
  -t \
  -m /a:entry/a:content                           -o 'url='       -v ./@src -n \
  -m /a:entry/m:properties/d:PackageHash          -o 'hash_b64='  -v .      -n \
  -m /a:entry/m:properties/d:PackageHashAlgorithm -o 'hash_type=' -v .      -n \
  <sample.xml
```
...returns something like:
```
url=https://www.powershellgallery.com/api/v2/package/PowerShellGet/2.2.5
hash_b64=Wkr3qmG2/w9Envo4To1EzXiZ1YZRWvnPe6JmwmpiWr8zwMDb4NR2zReYCvOaXHZNTKci51K+wD7UeKc6ODl8PA==
hash_type=SHA512
```
Of course, it would be the height of foolishness to `eval` this (or anything else coming in over the network), but the above is certainly a lot less error-prone than trying to parse XML with sed.
