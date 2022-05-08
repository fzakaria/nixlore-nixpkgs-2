From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: 9.0.3 -> 9.1.0 (to fix build)
Date: Sun, 08 May 2022 14:56:39 +0000
Message-ID: <170119.c1120433457@nixpkgs.nixlore.dev>
In-Reply-To: <170119@nixpkgs.nixlore.dev>
References: <170119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170119#issuecomment-1120433457
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect points to [17aa1e9b0a148df8366baac431ef78e82bcf3744](https://gitlab.kitware.com/vtk/vtk/-/commit/17aa1e9b0a148df8366baac431ef78e82bcf3744) as the first bad commit.

Bisection log
```
# bad: [285daeedd58eb890cb90d6e907d822eea3d2d092] Update version number to 9.1.0
# good: [5e2ca5f054de37638e7473148fddebf9a40f8c98] Update version number to 9.0.3
git bisect start 'v9.1.0' 'v9.0.3'
# good: [d47135a244f8ddddb7b91cf36ccd8f45fbdff4fa] Merge topic 'FindGDAL-typo-fix'
git bisect good d47135a244f8ddddb7b91cf36ccd8f45fbdff4fa
# bad: [3ae1a5ebb04f81ccc75354157e62bc7a2644e781] ci: update to sccache 0.2.15
git bisect bad 3ae1a5ebb04f81ccc75354157e62bc7a2644e781
# good: [81790b2b8482f2d89f5aad3099e451dece4f3763] Add unary transform method
git bisect good 81790b2b8482f2d89f5aad3099e451dece4f3763
# bad: [e9d8b97485d3bc80a814d06733e50aeb569614e9] Merge topic 'update-fides'
git bisect bad e9d8b97485d3bc80a814d06733e50aeb569614e9
# good: [acca4c262a3b5bfe568181c0479e314e16b6fe22] vtkIossReader: add object_id array
git bisect good acca4c262a3b5bfe568181c0479e314e16b6fe22
# bad: [63d1b734db49eabe0e14abbea835530bf1924b86] Merge topic 'qml_support'
git bisect bad 63d1b734db49eabe0e14abbea835530bf1924b86
# bad: [3c017da86e5dce77583692aac8aab37756b2f660] Add support for interactive vtk widgets in QtQuick views
git bisect bad 3c017da86e5dce77583692aac8aab37756b2f660
# good: [3d329e53da8c5885bf9a471dd9afc204148a1de2] Add support for interactive test
git bisect good 3d329e53da8c5885bf9a471dd9afc204148a1de2
# bad: [615f6746e70b605458f197459f6da543ac8124b6] Enable interactive mode for TestQQuickVTKRenderWindow
git bisect bad 615f6746e70b605458f197459f6da543ac8124b6
# good: [73bae4e83c59b39bf016491010480cc9aa91768a] Tidy up the QQuick window and item
git bisect good 73bae4e83c59b39bf016491010480cc9aa91768a
# good: [710582e946429faf52315906d0121aec3dea4cb1] Screenshot capability for QQuickVTKRenderWindow and QQuickVTKRenderItem
git bisect good 710582e946429faf52315906d0121aec3dea4cb1
# bad: [d164219c8e76abe9537e13048e11cf2a8735a4de] Add test for QQuickVTKRenderWindow
git bisect bad d164219c8e76abe9537e13048e11cf2a8735a4de
# bad: [17aa1e9b0a148df8366baac431ef78e82bcf3744] Generate a qmldir file for the VTK qml plugin
git bisect bad 17aa1e9b0a148df8366baac431ef78e82bcf3744
# first bad commit: [17aa1e9b0a148df8366baac431ef78e82bcf3744] Generate a qmldir file for the VTK qml plugin
```
