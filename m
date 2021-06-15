From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grafana: 8.0.1 -> 8.0.2
Date: Tue, 15 Jun 2021 11:37:18 +0000
Message-ID: <126928.c861424128@nixpkgs.nixlore.dev>
In-Reply-To: <126928@nixpkgs.nixlore.dev>
References: <126928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126928#issuecomment-861424128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=== RUN   TestPatchLibraryElement/When_an_admin_tries_to_patch_a_library_panel_with_folder_only,_it_should_change_folder_successfully_and_return_correct_result
    libraryelements_test.go:291: Truncating DB tables
    libraryelements_test.go:329: Creating folder with title and UID "ScenarioFolder"
    libraryelements_patch_test.go:85: Creating folder with title and UID "NewFolder"
    libraryelements_patch_test.go:100: Result mismatch (-want +got):
          libraryelements.libraryElement{
                ... // 8 identical fields
                Model:   {"datasource": string("${DS_GDEV-TESTDATA}"), "description": string("A description"), "id": float64(1), "title": string("Text - Library Panel"), ...},
                Version: 2,
                Meta: libraryelements.LibraryElementDTOMeta{
                        ... // 2 identical fields
                        ConnectedDashboards: 0,
                        Created:             Inverse(Time, int64(1623755869)),
        -               Updated:             time.Time(Inverse(Time, int64(1623755869))),
        +               Updated:             time.Time(Inverse(Time, int64(1623755870))),
                        CreatedBy:           {ID: 1, Name: "user_in_db", AvatarURL: "/avatar/402d08de060496d6b6874495fe20f5ad"},
                        UpdatedBy:           {ID: 1, Name: "signed_in_user", AvatarURL: "/avatar/37524e1eb8b3e32850b57db0a19af93b"},
                },
          }
```

@ofborg build grafana
