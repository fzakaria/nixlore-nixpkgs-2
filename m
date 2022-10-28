From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Fri, 28 Oct 2022 20:26:23 +0000
Message-ID: <190960.rc1008443530@nixpkgs.nixlore.dev>
In-Reply-To: <190960.patch.e09449491576@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.patch.e09449491576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r1008443530
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/hardcode-gsettings.cocci b/pkgs/development/libraries/glib/hardcode-gsettings.cocci
> @@ -0,0 +1,69 @@
> [...]
> +
> +def register_cpp_constant(const_name, val):
> +    cpp_constants[const_name] = val.strip()
> +
> +def resolve_cpp_constant(const_name):
> +    return cpp_constants.get(const_name, const_name)
> +
> +schema_to_var = json.load(open("./glib-schema-to-var.json"));

Please close the file as a best practice:

```suggestion
with open("./glib-schema-to-var.json") as mapping_file:
    schema_to_var = json.load(mapping_file)
```
