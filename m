From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Fri, 28 Oct 2022 20:26:43 +0000
Message-ID: <190960.rc1008443950@nixpkgs.nixlore.dev>
In-Reply-To: <190960.patch.e09449491576@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.patch.e09449491576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r1008443950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/hardcode-gsettings.cocci b/pkgs/development/libraries/glib/hardcode-gsettings.cocci
> @@ -0,0 +1,69 @@
> [...]
> +schema_to_var = json.load(open("./glib-schema-to-var.json"));
> +
> +def get_schema_directory(schema_path):
> +    # Sometimes the schema id is referenced using C preprocessor #define constant in the same file
> +    # let’s try to resolve it first.
> +    schema_path = resolve_cpp_constant(schema_path.strip()).strip('"')
> +    if schema_path in schema_to_var:
> +      return f'"@{schema_to_var[schema_path]}@"'

```suggestion
        return f'"@{schema_to_var[schema_path]}@"'
```
