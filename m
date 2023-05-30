From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.15.3 -> 0.16.3
Date: Tue, 30 May 2023 18:08:20 +0000
Message-ID: <233615.c1568859152@nixpkgs.nixlore.dev>
In-Reply-To: <233615@nixpkgs.nixlore.dev>
References: <233615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233615#issuecomment-1568859152
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/7442383/0b87ef5f-ea38-4fc1-9568-668890d77edd)

would be easy to implement, here's how it's done:

```go
	// GitHub selfupdate
	// ghupdate.MustRegister(app, app.RootCmd, nil)

	app.RootCmd.AddCommand(&cobra.Command{
		Use: "update",
		Run: func(command *cobra.Command, args []string) {
			fmt.Println("Due to not compiling against FHS compliant paths, the update command is disabled in the nixpkgs build to avoid confusion.")
		},
	})
```

since this uses mostly standard components and documented ways to implement custom CLI commands, it shouldn't be prone to break.

(And sorry for the typos, I just hacked this together)
