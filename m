From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.voluptuous-serialize: enable tests
Date: Sat, 16 Jan 2021 11:36:42 +0000
Message-ID: <109483.rc558843589@nixpkgs.nixlore.dev>
In-Reply-To: <109483.patch.9bf0304ee9f1@nixpkgs.nixlore.dev>
References: <109483@nixpkgs.nixlore.dev> <109483.patch.9bf0304ee9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109483#discussion_r558843589
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/voluptuous-serialize/default.nix b/pkgs/development/python-modules/voluptuous-serialize/default.nix
> @@ -1,33 +1,32 @@
> [...]
> +, pytestCheckHook
> +}:
>  
>  buildPythonPackage rec  {
>    pname = "voluptuous-serialize";
>    version = "2.4.0";
>  
> -  disabled = !isPy3k;

It doesn't build on Python2 with the following error:
```
Check whether the following modules can be imported: voluptuous_serialize
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/9j34pp0ajq2hzb3hi7zv0l3bpszm4n43-python-2.7.18/lib/python2.7/importlib/__init__.py", line 37, in import_module
    __import__(name)
  File "/nix/store/5jv5hiimrkwld75prpxh6a4hf1zps0jy-python2.7-voluptuous-serialize-2.4.0/lib/python2.7/site-packages/voluptuous_serialize/__init__.py", line 17
    def convert(schema, *, custom_serializer=None):
                         ^
SyntaxError: invalid syntax
```
So we should keep this line.
