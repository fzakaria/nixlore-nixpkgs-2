From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] qt6: 6.4.3 -> 6.5.0
Date: Sun, 16 Apr 2023 13:26:24 +0000
Message-ID: <224469.c1510381417@nixpkgs.nixlore.dev>
In-Reply-To: <224469@nixpkgs.nixlore.dev>
References: <224469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224469#issuecomment-1510381417
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a hack to make texworks compile:
```
--- a/src/scripting/Script.cpp
+++ b/src/scripting/Script.cpp
@@ -350,10 +350,6 @@ Script::MethodResult Script::doCallMethod(QObject * obj, const QString& name,
                        // no return type
                        retValArg = QGenericReturnArgument();
                }
-               else if (typeName == QString::fromLatin1("QVariant")) {
-                       // QMetaType can't construct QVariant objects
-                       retValArg = Q_RETURN_ARG(QVariant, result);
-               }
                else {
                        // Note: These two lines are a hack!
                        // QGenericReturnArgument should not be constructed directly; if
```
Obviously It would break the scripting functionality though.
