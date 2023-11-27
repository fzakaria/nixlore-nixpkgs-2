From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] josm: add update script
Date: Mon, 27 Nov 2023 19:31:10 +0000
Message-ID: <246258.rc1406649591@nixpkgs.nixlore.dev>
In-Reply-To: <246258.patch.9b237619c777@nixpkgs.nixlore.dev>
References: <246258@nixpkgs.nixlore.dev> <246258.patch.9b237619c777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246258#discussion_r1406649591
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/josm/update_script.py b/pkgs/applications/misc/josm/update_script.py
> @@ -0,0 +1,82 @@
> [...]
> +    json.dump(versions, versions_file, indent=2)
> +    versions_file.write("\n")
> +
> +# Commit the result:
> +logging.info("Committing changes...")
> +commit_message = f"josm: {old_version} -> {new_version}"
> +subprocess.run(['git', 'add', versions_file_path], check=True)
> +subprocess.run(['git', 'commit', '--file=-'], input=commit_message.encode(), check=True)

```suggestion
# when invoked as an updateScript, UPDATE_NIX_ATTR_PATH will be set
if "UPDATE_NIX_ATTR_PATH" not in os.environ:
    logging.info("Committing changes...")
    commit_message = f"josm: {old_version} -> {new_version}"
    subprocess.run(['git', 'add', versions_file_path], check=True)
    subprocess.run(['git', 'commit', '--file=-'], input=commit_message.encode(), check=True)
```
